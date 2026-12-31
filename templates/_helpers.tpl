{{ define "sources" -}}
{{- /*
  The macOS version in an asset's name is the minimum version it supports.
  macOS-11 comes first, as some releases have both macOS-11 and macOS-12 assets.
*/ -}}
{{- if .DownloadURL "macOS-11" "arm64" }}
  on_arm do
    sha256 '{{ .SHA256 "macOS-11" "arm64" }}'
    url '{{ .DownloadURL "macOS-11" "arm64" }}'
    depends_on macos: :big_sur
  end
{{- else if .DownloadURL "macOS-12" "arm64" }}
  on_arm do
    sha256 '{{ .SHA256 "macOS-12" "arm64" }}'
    url '{{ .DownloadURL "macOS-12" "arm64" }}'
    depends_on macos: :monterey
  end
{{- end }}
{{- if .DownloadURL "macOS-11" "x86_64" }}
  on_intel do
    sha256 '{{ .SHA256 "macOS-11" "x86_64" }}'
    url '{{ .DownloadURL "macOS-11" "x86_64" }}'
    depends_on macos: :big_sur
  end
{{- else if .DownloadURL "macOS-12" "x86_64" }}
  on_intel do
    sha256 '{{ .SHA256 "macOS-12" "x86_64" }}'
    url '{{ .DownloadURL "macOS-12" "x86_64" }}'
    depends_on macos: :monterey
  end
{{- end }}
{{- end -}}
