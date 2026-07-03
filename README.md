Local AI From Anywhere (LAFA) is a simple way to run an AI model locally on your Mac and access it from your other devices through Tailscale.

It installs llama.cpp to run the model, Open WebUI to provide a chat interface, and a sample GGUF model with vision support.

Everything runs on your Mac. 

1. Download the files
    Download these three files from the repository and keep them together in the same folder:
    install.sh
    start.sh
    stop.sh

2. Make all three scripts executable
    Open Terminal.
    Type chmod +x followed by a space, then drag all three files into the Terminal window.

    The command should look similar to this:
    chmod +x /path/to/install.sh /path/to/start.sh /path/to/stop.sh

    Press Enter.
    You only need to do this once.

3. Run the installer
    Run install.sh by dragging it into Terminal and pressing Enter, or run:
    /path/to/install.sh

    The installer will install:
    llama.cpp
    uv
    Open WebUI support
    
    The sample Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-Q4_K_M.gguf model (5.34 GB)
    The mmproj-Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-f16.gguf vision projector (990 MB)

    The files are saved in:
    /Desktop/LAFA/models
    
    If Tailscale is not installed, the installer opens the official Tailscale download page.

4. Set up Tailscale for access from anywhere
    Tailscale is optional if you only want to use LAFA directly on your Mac.
    To access LAFA from your phone, iPad, laptop, or another computer, install Tailscale and create an account.
    Sign into the same Tailscale account on your Mac and on every device you want to use.
    Tailscale creates a private encrypted connection between your devices. LAFA uses Tailscale Serve, not Tailscale Funnel, so the page is not intentionally exposed to the public internet.

5. Start LAFA
    Run:
    /path/to/start.sh

    The script starts the sample model with llama.cpp, starts Open WebUI, creates the private Tailscale connection when Tailscale is available, and opens:
    http://127.0.0.1:3000

6. On first run create an Open WebUI administrator account
    This must be done before connecting other devices.
    After admin account creation the open "http://127.0.0.1:3000" line can be taken out of start.sh if you dont want the window to auto open.

7. What start.sh does
    The -m line selects the main GGUF language model:
    -m "$HOME/Desktop/LAFA/models/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-Q4_K_M.gguf"

    The --mmproj line loads the multimodal projector:
    --mmproj "$HOME/Desktop/LAFA/models/mmproj-Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-f16.gguf"


    The mmproj file is what gives this model its vision capability. Without the mmproj file, normal text chat can still work, but the model will not be able to properly process uploaded images.
    The --jinja option tells llama.cpp to use the chat template stored with the model so messages are formatted correctly.

    The context setting is:
    --ctx-size 50000

    Context size controls how much text and conversation history the model can hold at once.
    A larger context uses more memory and can slow the model down.
    A smaller context uses less memory and may run faster.
    To change it, open start.sh in a text editor and replace 50000 with another number.

    For example:
    --ctx-size 8192

    8192 is a safer starting point for Macs with less available memory.
    The -ngl 99 setting sends the model layers to the Apple GPU through Metal.
    The -fa on setting enables flash attention when supported.
    The --parallel 1 setting allows one active generation slot at a time.

    The --host 127.0.0.1 settings keep llama.cpp and Open WebUI available only on the Mac itself. Tailscale Serve then provides the private remote connection.
    Do not change 127.0.0.1 to 0.0.0.0 unless you understand the network security consequences.
    
8. Stop LAFA
    Run:
    /path/to/stop.sh
    This stops llama.cpp and Open WebUI and resets the Tailscale Serve connection.

9. Use another GGUF model
    The installer includes a sample model so LAFA works without requiring the user to find one first.
    You can also download other GGUF models from Hugging Face:

    https://huggingface.co/

    Put the GGUF file in:
    ~/Desktop/LAFA/models


    Then open start.sh and replace the filename after -m with the exact name of the new model.
    If the new model supports vision, download its matching mmproj file and replace the filename after --mmproj.

    The mmproj must match the model. Do not use a projector from an unrelated model.
    If the model is text-only, remove the entire --mmproj line.

10. Open the scripts by double-clicking
    For easier use, right-click start.sh and select Get Info.
    Under Open with, choose Terminal.
    After that, double-click start.sh to start LAFA and double-click stop.sh to stop it.

