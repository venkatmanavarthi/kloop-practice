# Find your way around

The shell always has a **current directory**; relative paths start from it. `/` is the root of everything, `~` is your home, `.` is here and `..` is one level up.

    pwd                       # where am I?
    ls -la                    # what's here, with hidden files (-a) and details (-l)
    cd logs && ls && cd ..
    head -n 5 logs/app.log    # first lines; tail -n 5 for the last, tail -f to follow
    less logs/app.log         # page through (q quits, /word searches)
    mkdir -p a/b/c            # -p makes every missing level
    cp file dest   mv old new   rm file   rm -r folder

## Your task

Make a folder `archive/2026/`, and put a **copy** of `logs/app.log` in it (the original stays where it is).
