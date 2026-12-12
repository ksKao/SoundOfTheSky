using System;
using System.Collections.Generic;
using DG.Tweening;
using UnityEngine;

public class AudioManager : Singleton<AudioManager>
{
    private readonly Dictionary<string, AudioSource> _audioSources = new();
    private AudioSource _voiceAudioSource;
    private bool _wasVoicePlaying = false;

    public event Action OnVoiceFinish;

    public bool IsVoicePlaying => _voiceAudioSource != null && _voiceAudioSource.isPlaying;

    protected override void Awake()
    {
        base.Awake();

        _voiceAudioSource = gameObject.AddComponent<AudioSource>();
        _voiceAudioSource.loop = false;

        AudioListener.volume =
            PlayerPrefs.GetInt(SettingsMenu.PLAYER_PREFS_VOLUME_KEY, 100) / 100f;
    }

    public void Update()
    {
        if (_wasVoicePlaying && !IsVoicePlaying)
        {
            OnVoiceFinish?.Invoke();
        }

        _wasVoicePlaying = IsVoicePlaying;
    }

    public void PlayAudio(string name, bool loop)
    {
        // check if audio exist in the list
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            audioSource = gameObject.AddComponent<AudioSource>();
            _audioSources.Add(name, audioSource);

            audioSource.clip = Resources.Load<AudioClip>($"Audio/{name}");
        }

        audioSource.loop = loop;
        audioSource.Play();
    }

    public void PlayVoice(string name)
    {
        _voiceAudioSource.clip = Resources.Load<AudioClip>(
            $"Audio/Voices/{name}"
        );

        _voiceAudioSource.Play();
    }

    public void StopVoice()
    {
        if (_voiceAudioSource != null)
        {
            _voiceAudioSource.Stop();
        }
    }

    public void PlayAudioWithDuration(string name, float duration)
    {
        // check if audio exist in the list
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            audioSource = gameObject.AddComponent<AudioSource>();
            _audioSources.Add(name, audioSource);

            audioSource.clip = Resources.Load<AudioClip>($"Audio/{name}");
        }

        audioSource.Play();
        DOVirtual.DelayedCall(duration, () => audioSource.Stop());
    }

    public float GetVolume(string name)
    {
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            Debug.LogWarning($"Audio {name} does not exist.");
            return 0;
        }

        return audioSource.volume;
    }

    public void SetVolume(string name, float volume)
    {
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            Debug.LogWarning($"Audio {name} does not exist.");
            return;
        }

        audioSource.volume = volume;
    }

    public void StopAudio(string name)
    {
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            Debug.LogWarning($"Audio {name} does not exist.");
            return;
        }

        DOTween.Kill(GetFadeTweenId(name));
        audioSource.Stop();
        _audioSources.Remove(name);
    }

    public void StopAllAudio()
    {
        foreach (KeyValuePair<string, AudioSource> audioSource in _audioSources)
        {
            DOTween.Kill(GetFadeTweenId(audioSource.Key));
            audioSource.Value.Stop();
        }
    }

    public static string GetFadeTweenId(string name)
    {
        return $"audio_fade_{name}";
    }

    private void OnDestroy()
    {
        foreach (string name in _audioSources.Keys)
        {
            DOTween.Kill(GetFadeTweenId(name));
        }
    }

    public List<AudioTrackSerializable> GetActiveAudioTracks()
    {
        List<AudioTrackSerializable> tracks = new();

        foreach (KeyValuePair<string, AudioSource> audioSource in _audioSources)
        {
            if (audioSource.Value.isPlaying)
            {
                tracks.Add(
                    new AudioTrackSerializable
                    {
                        name = audioSource.Key,
                        loop = audioSource.Value.loop,
                        volume = audioSource.Value.volume,
                    }
                );
            }
        }

        return tracks;
    }

    public float GetSongDuration(string name)
    {
        if (!_audioSources.TryGetValue(name, out AudioSource audioSource))
        {
            return 0;
        }

        return audioSource.clip.length;
    }
}
