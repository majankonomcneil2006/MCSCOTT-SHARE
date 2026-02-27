<!DOCTYPE HTML>
<HTML>
    <HEAD> 
        <TITLE>MCSCOTT SHARE</TITLE>
    </HEAD>
    <BODY>
        <H1>WELCOME TO MCSCOTT SHARE</H1>
        <SCRIPT SRC=""SCRIPT.JS"></SCRIPT>
    </BODY>
    <form ID ="UPLOADFORM">
        <input type="file"ID="FILEINPUT"ACCEPT=".MP3, .MP4,.M4A, .MKV, .WAV"/>
        <input TYPE="TEXT"ID="TITLE"PLACEHOLDER="TITLE"/>
        <button TYPE="BUTTON"ONCLICK="UPLOADFILE()">UPLOAD</button>
    </form>
        <script>
            function UPLOADFILE(){
                var file = document.getElementById("FILEINPUT").files[0];
                var title = document.getElementById("TITLE").value;
                var formData = new FormData();
                formData.append("file",file);
                formData.append("title",title);
                var xhr = new XMLHttpRequest();
                xhr.open("POST","/upload",true);
                xhr.send(formData);
        </script>
        <audio id="player"controls> <source src="song.mp3" type="audio/mpeg">
        </audio>
        <button onclick="playAudio()">Play</button>
        <button onclick="pauseAudio()">Pause</button>
        <script>
            const player = document.getElementById("player");
            function playAudio(){
                player.play();
            }
            function pauseAudio(){
                player.pause();
            }
        </script>
        <div class="player"
        <img class="cover-art"src="cover.jpg"alt="Cover Art"/>
        <div class="info">
            <h2 class="title">Song Title</h2>
            <p class="artist">Artist Name</p>
        </div>
        <div class="controls">
            <button id="play">Play</button>
            <button id="pause">Pause</button>
            <button id="next">Next</button>
            <button id="prev">Previous</button>
            <input type="range"id="volume"min="0"max="1"step="0.01"value="0.5"/>
            <button id="shuffle">Shuffle</button>
            <button id="repeat">Repeat</button>
            <button id="playlist">Playlist</button>
            <button id="lyrics">Lyrics</button>
            <button id="share">Share</button>
            <button id="download">Download</button>
            <button id="mute">Mute</button>
        </div>
        <input type="range"id="progress" />
        </div>
        .player {
            background: #282828;
            color:white;
            padding:10px;
            display:flex;
            align-item:center;
        }
        cover-art {
            width:50px;
            height:50px;
            border-radius:  
        }
        .controls button {
            background: none;
            border: none;
            color: white;
            font-size: 20px;
            margin: 0 10px;
        }
        const playbtn = document.getElementById("play");
        const audio = new Audio("song.mp3");
        playbtn.onclick = () => {
            audio.play();
        playbtn,textcontent = "Pause";
        }:
        player/
        -index.html
        -script.js
        -song.mp3
        -cover.jpg
        -style.css
        git init
        git add .
        git commit -m "mscott share "
        git branch -M main
        git remote add origin https://github.com/mcscott/mcscott-share.git
        git push -u origin main
        </HTML>
