# Bob can't edit the plan

`team/` is where the shop team keeps its plans. Alice wrote `team/plan.txt`, and Bob can't change it:

    su bob -c 'echo "- order more cups" >> /lab/team/plan.txt'

And it'll keep happening: every new file Alice creates there is hers alone.

## Your task

Let the team edit `team/plan.txt`, and make new files in `team/` belong to the `shop` group.
