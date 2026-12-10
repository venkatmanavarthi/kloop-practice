set -e
cd "$LAB_DIR"
mkdir -p team && chown root:shop team && chmod 770 team
su alice -c 'printf "Plan for the sale\n- new menu\n" > /lab/team/plan.txt'
