defmodule FrankFerreira.Projects do
  @moduledoc """
  Single source of truth for the projects shown across the site.

  Both the Projects index (`FrankFerreiraWeb.ProjectsLive`) and the home page
  "Recently shipped" section read from here, so the two never drift apart.
  """

  import FrankFerreiraWeb.Gettext

  # Pinned on the home page whatever its date: it leads the "Recently shipped"
  # strip and is the project named in Now / Status.
  @pinned_id "baenao"

  @doc "Every project, newest editorial order first."
  def list do
    [
      %{
        id: "baenao",
        name: "Baenão",
        date: ~D[2026-12-31],
        image: "/images/baenao.jpg",
        description:
          gettext(
            "3D browser game set in Clube do Remo's stadium. Walk around, kick a ball with other fans, and try to score."
          ),
        full_description:
          gettext(
            "Baenão is Clube do Remo's stadium in Belém, rebuilt in 3D to run right in the browser. You walk around, kick a ball with whoever is online, take on another fan in a penalty shootout, and climb the ranking. There is also Dia de Remo, which reenacts Remo 2x1 Athletico-PR with the crowd and the songs. The 3D is Three.js, and the server is Elixir with Phoenix Channels and SQLite, deployed on Fly.io. It is a fan project, free and unofficial."
          ),
        url: "https://baenao.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "Three.js", logo: "threejs.org"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "re-pa-na-lambada",
        name: "Re-Pa na Lambada",
        date: ~D[2026-12-29],
        image: "/images/repanalambada.png",
        description:
          gettext(
            "Rhythm game where every card is a Remo x Paysandu match, to the beat of a lambada."
          ),
        full_description:
          gettext(
            "Re-Pa na Lambada is a rhythm game in the style of Guitar Hero, and each card is a Remo x Paysandu match. The card runs down the lane of whoever won (draws have their own lane) and you hit it on the beat. You can play all 824 matches or only the 445 official ones, on three difficulty levels. Or just watch it play itself. Built with Elixir, Phoenix, and LiveView, with match data from Enciclopédia do Leão."
          ),
        url: "https://lambada.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "LiveView", logo: "phoenixframework.org"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "corneta-e-clarim",
        name: "Corneta e Clarim",
        date: ~D[2026-12-27],
        image: "/images/corneta.png",
        description:
          gettext("A bugle to play in the browser with the keyboard, mouse, or touch."),
        full_description:
          gettext(
            "Corneta e Clarim is a bugle you play in the browser. Each key from A to J is a note, and holding it down makes you blow harder. You pick between a bugle in B flat, one in G, and a clarion in E flat. Everything lives in a single HTML file, with no dependencies and no audio files: the sound is generated on the spot with the Web Audio API. Open-source."
          ),
        url: "https://corneta.frankferreira.com.br",
        github: "https://github.com/franknfjr/corneta",
        tech: [
          %{name: "HTML", logo: "/images/html5-logo.svg"},
          %{name: "CSS", logo: "/images/css3-logo.svg"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "paciencia-aurora",
        name: "Paciência Aurora",
        date: ~D[2026-12-25],
        image: "/images/pacienciaaurora.png",
        description:
          gettext(
            "Klondike solitaire with big cards and no ads, on the web and on the Play Store."
          ),
        full_description:
          gettext(
            "Paciência Aurora is classic Klondike solitaire, with big cards and a clean table. You draw one card or three, undo up to 100 moves, and ask for a hint when you get stuck. Close it whenever you want, the game picks up where you left off. No account and no ads, and the Android app works offline. The game is HTML, CSS, and JavaScript, the same code on the web and inside the app."
          ),
        url: "https://paciencia.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Android", logo: "android.com"},
          %{name: "HTML", logo: "/images/html5-logo.svg"},
          %{name: "CSS", logo: "/images/css3-logo.svg"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "unissono",
        name: "Uníssono",
        date: ~D[2026-12-25],
        image: "/images/unissono.png",
        description:
          gettext(
            "Tuner for guitar, bass, ukulele, violin, and cavaquinho, on the web and on the Play Store."
          ),
        full_description:
          gettext(
            "Uníssono is a tuner for string instruments: guitar, bass, ukulele, violin, and cavaquinho. You play one string at a time and follow the screen until it reaches the green range. It finds the string by itself, or you choose it by hand, and there are alternate tunings like Drop D and DADGAD. The microphone is only used to measure the pitch. The sound is analyzed on your own device, so nothing is recorded or sent anywhere."
          ),
        url: "https://unissono.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Android", logo: "android.com"},
          %{name: "HTML", logo: "/images/html5-logo.svg"},
          %{name: "CSS", logo: "/images/css3-logo.svg"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "oculpado",
        name: "O Culpado",
        date: ~D[2026-07-05],
        image: "/images/oculpado.png",
        description:
          gettext(
            "Real-time app where fans vote on who to blame for a team's elimination, updating live for everyone on the page."
          ),
        full_description:
          gettext(
            "O Culpado takes matches where a team was knocked out or lost and shows only the players who actually took the field for the losing side. You point at as many as you want as the ones to blame, and the vote updates in real time for everyone watching. Fan opinion turned into a live ranking, built with Elixir, Phoenix, and LiveView with PubSub, SQLite for persistence, and deployed on Fly.io. Open-source."
          ),
        url: "https://oculpado.fly.dev",
        github: "https://github.com/franknfjr/oculpado",
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "LiveView", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "serpent",
        name: "Serpent",
        date: ~D[2026-05-23],
        image: "/images/serpent.svg",
        description:
          gettext(
            "Retro 8-bit snake game for Android with skins, ranking, and chiptune soundtrack. Out now on the Play Store."
          ),
        full_description:
          gettext(
            "Serpent revisits the classic Nokia snake with chiptune music synthesized in real time, unlockable skins, achievements, and a global ranking. Free, offline-first, no login. Built natively for Android and available on the Play Store. This entry is the landing page for the game."
          ),
        url: "https://serpent.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Android", logo: "android.com"},
          %{name: "Kotlin", logo: "kotlinlang.org"},
          %{name: "HTML", logo: "/images/html5-logo.svg"}
        ]
      },
      %{
        id: "parazao-da-memoria",
        name: "Parazão da Memória",
        date: ~D[2026-05-07],
        image: "/images/parazaodamemoria.png",
        description:
          gettext(
            "Pará-themed memory card game with sound, speech, and haptics. Built with Expo and React Native, and available on the Play Store."
          ),
        full_description:
          gettext(
            "Parazão da Memória is a memory card game themed around Pará. It pairs cards with sound effects, spoken cues, and haptic feedback for a tactile feel, built with Expo and React Native (TypeScript). It is available for Android on the Play Store."
          ),
        url: "https://parazaodamemoria.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "Expo", logo: "expo.dev"},
          %{name: "React Native", logo: "reactnative.dev"},
          %{name: "TypeScript", logo: "typescriptlang.org"}
        ]
      },
      %{
        id: "hugo-andre-personal",
        name: "Hugo André Personal",
        date: ~D[2026-03-20],
        image: "/images/hugoandrepersonal.png",
        description:
          gettext("Personal trainer website for body transformation programs for women 40+."),
        full_description:
          gettext(
            "Professional website developed for Hugo André Personal, a personal trainer with 15+ years of experience specializing in body transformation for women 40+. Features training programs, workout details, and WhatsApp integration for client contact. Built with React and Vite, deployed on Vercel."
          ),
        url: "https://hugoandrepersonal.com.br",
        github: nil,
        tech: [
          %{name: "React", logo: "react.dev"},
          %{name: "Vite", logo: "vite.dev"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "entregador-das-galaxias",
        name: "Entregador das Galaxias",
        date: ~D[2026-03-06],
        image: "/images/entregadordasgalaxias.png",
        description:
          gettext(
            "Educational space delivery game built as a fun challenge for kids with trending themes in Brazil."
          ),
        full_description:
          gettext(
            "Entregador das Galaxias is an educational browser game created as a challenge for my niece Sofia, combining trending themes in Brazil 2026 in a playful and non-violent format. Built with pure HTML, CSS, and JavaScript, it features a space delivery adventure designed to be fun and relevant for kids."
          ),
        url: "https://entregadordasgalaxias.frankferreira.com.br",
        github: "https://github.com/franknfjr/entregador-das-galaxias",
        tech: [
          %{name: "HTML", logo: "/images/html5-logo.svg"},
          %{name: "CSS", logo: "/images/css3-logo.svg"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "circuito-das-plantas",
        name: "Circuito das Plantas",
        date: ~D[2026-03-06],
        image: "/images/circuitodasplantas.png",
        description:
          gettext(
            "Product catalog and showcase for requesting plants, seedlings, and gardening products."
          ),
        full_description:
          gettext(
            "Product catalog and showcase developed for Circuito das Plantas, a plant shop offering a wide variety of plants, seedlings, and gardening products. A modern, responsive application built with React and Vite, featuring a product catalog and showcase for requesting products."
          ),
        url: "https://circuitodasplantas.com.br",
        github: nil,
        tech: [
          %{name: "React", logo: "react.dev"},
          %{name: "Vite", logo: "vite.dev"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "bruna-caroline",
        name: "Bruna Caroline",
        date: ~D[2026-03-05],
        image: nil,
        description:
          gettext(
            "Professional website for psychologist Bruna Caroline with online and in-person psychotherapy services."
          ),
        full_description:
          gettext(
            "Professional website developed for psychologist Bruna Caroline, offering online and in-person psychotherapy services. A modern, responsive single-page application built with React and Vite, deployed on Vercel."
          ),
        url: "https://brunacaroline.com.br",
        github: nil,
        tech: [
          %{name: "React", logo: "react.dev"},
          %{name: "Vite", logo: "vite.dev"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "mario-artur",
        name: "Mario Artur",
        date: ~D[2026-03-04],
        image: "/images/marioartur.png",
        description:
          gettext(
            "Landing page for football player Mario Artur with player profile and career info."
          ),
        full_description:
          gettext(
            "Landing page developed for football player Mario Artur (Lateral / Meio Campista). A modern, responsive single-page application built with React and Vite, featuring the player's profile, career highlights, and contact information."
          ),
        url: "https://marioartur.com",
        github: nil,
        tech: [
          %{name: "React", logo: "react.dev"},
          %{name: "Vite", logo: "vite.dev"},
          %{name: "JavaScript", logo: "javascript.dev.br"}
        ]
      },
      %{
        id: "tarefinhas",
        name: "Tarefinhas",
        date: ~D[2026-02-14],
        image: "/images/tarefinhas.png",
        description:
          gettext(
            "Mobile task management app with custom categories, filters, and confetti celebrations."
          ),
        full_description:
          gettext(
            "Tarefinhas is a mobile task management app for Android, designed to organize tasks in a simple and fun way. Built with React Native and Expo, it features custom categories, task filtering, and confetti celebrations for completed tasks."
          ),
        url: "https://tarefinhas.frankferreira.com.br",
        github: nil,
        tech: [
          %{name: "React Native", logo: "reactnative.dev"},
          %{name: "Expo", logo: "expo.dev"},
          %{name: "TypeScript", logo: "typescriptlang.org"}
        ]
      },
      %{
        id: "agenda-letiva",
        name: "Agenda Letiva",
        date: ~D[2025-12-01],
        image: "/images/agendaletiva.png",
        description:
          gettext(
            "School management platform for student assessments, grades, and academic scheduling."
          ),
        full_description:
          gettext(
            "School management platform developed for Agenda Letiva, providing tools for managing student assessments, grades, and academic scheduling. Built with Elixir, Phoenix, and LiveView, offering a real-time, responsive interface for educators and administrators."
          ),
        url: "https://agendaletiva.com.br",
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "LiveView", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "voce-decide",
        name: "VoceDecide",
        date: ~D[2024-12-03],
        image: nil,
        description:
          gettext("Real-time interactive voting app for live presentations and talks."),
        full_description:
          gettext(
            "VoceDecide is a real-time interactive voting application designed for live presentations and talks. Built with Elixir, Phoenix, and LiveView, it allows the audience to vote and decide what happens next during a presentation."
          ),
        url: "https://voce-decide.fly.dev",
        github: "https://github.com/franknfjr/voce_decide",
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "LiveView", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "voter-system",
        name: gettext("Voter Intentions System"),
        date: ~D[2024-08-07],
        image: nil,
        description: gettext("Platform for collecting and analyzing voter preference data."),
        full_description:
          gettext(
            "The Voter Intentions System is a digital platform designed to facilitate the collection and analysis of data related to voters' preferences in a specific political context."
          ),
        url: nil,
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "mdown-ex",
        name: "Mdown_ex",
        date: ~D[2023-09-15],
        image: nil,
        description: gettext("Converts Markdown files to HTML and Livebook using Elixir."),
        full_description:
          gettext(
            "The Markdown in Elixir project converts Markdown files to HTML and Livebook using the Elixir language, leveraging its efficiency and scalability. It provides a flexible solution for developers to format text quickly and effectively in various online and data development contexts."
          ),
        url: "https://github.com/franknfjr/md2livemd",
        github: "https://github.com/franknfjr/md2livemd",
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"}
        ]
      },
      %{
        id: "healthcare",
        name: gettext("Healthcare"),
        date: ~D[2019-12-01],
        image: nil,
        description:
          gettext("Dashboard for patient appointments, medications, and hospital indicators."),
        full_description:
          gettext(
            "The 'Healthcare' app provides a comprehensive overview of patient appointments, medications, phone calls, surgeries, financial transactions, and other relevant data, offering healthcare professionals a detailed insight into daily hospital indicators for better management and decision-making."
          ),
        url: nil,
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"},
          %{name: "LiveView", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "cdn",
        name: "CDN",
        date: ~D[2019-08-01],
        image: nil,
        description: gettext("Internal content delivery network for file management."),
        full_description:
          gettext(
            "The CDN (Content Delivery Network) system developed in Elixir was initially designed for internal file management. Using the Elixir language, the system offered an efficient and scalable solution to manage content distribution, optimizing access and file delivery across a network."
          ),
        url: nil,
        github: nil,
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"}
        ]
      },
      %{
        id: "elixir-phoenix",
        name: gettext("Introduction to Elixir and Phoenix"),
        date: ~D[2018-06-25],
        image: nil,
        description:
          gettext("Educational repository for Elixir and Phoenix mini-course at UFRA."),
        full_description:
          gettext(
            "Repository for the Elixir and Phoenix mini-course, provided by the Applied Computing Laboratory at UFRA, functioning as a central repository for educational materials tailored to students and tech enthusiasts keen on exploring the dynamic realms of Elixir and Phoenix development."
          ),
        url: "https://github.com/franknfjr/elixir-phoenix",
        github: "https://github.com/franknfjr/elixir-phoenix",
        tech: [
          %{name: "Elixir", logo: "elixir-lang.org"},
          %{name: "Phoenix", logo: "phoenixframework.org"}
        ]
      },
      %{
        id: "irrisusten",
        name: gettext("IrriSusten"),
        date: ~D[2018-04-29],
        image: "/images/irrisusten.png",
        description:
          gettext(
            "Information system to manage plantation irrigation with web and mobile interfaces."
          ),
        full_description:
          gettext(
            "The study introduces Irrisusten, an information system to manage plantation irrigation. It automates agricultural production control and reduces water wastage. It features web and mobile interfaces, utilizing physical components like Arduino Uno, sensors, relays, and Bluetooth modules."
          ),
        url: "https://sol.sbc.org.br/index.php/wcama/article/view/2941",
        github: "https://github.com/franknfjr/irrisusten",
        tech: [
          %{name: "Android", logo: "android.com"},
          %{name: "Arduino", logo: "arduino.cc"}
        ]
      }
    ]
  end

  @doc """
  Projects for the home page "Recently shipped" strip: the pinned one first,
  then the most recently dated.
  """
  def recent(limit \\ 3) do
    {pinned, others} = Enum.split_with(list(), &(&1.id == @pinned_id))

    Enum.take(pinned ++ Enum.sort_by(others, & &1.date, {:desc, Date}), limit)
  end

  @doc "The pinned project, shown as what's currently shipping in Now / Status."
  def shipping do
    hd(recent(1))
  end
end
