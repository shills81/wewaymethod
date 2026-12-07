import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt, numpy as np
from matplotlib import font_manager as fm
plt.rcParams.update({'font.family':'Inter','font.size':10,'axes.edgecolor':'#9a978f','axes.labelcolor':'#1E1E20',
 'xtick.color':'#55534e','ytick.color':'#55534e','axes.spines.top':False,'axes.spines.right':False,
 'figure.facecolor':'#F5F2EC','axes.facecolor':'#F5F2EC','savefig.facecolor':'#F5F2EC','axes.grid':True,
 'grid.color':'#e2ded5','grid.linewidth':0.8,'axes.axisbelow':True,'legend.frameon':False})
OR='#E8702C'; BL='#257de0'; GR='#8a8780'; INK='#1E1E20'; SUB='#55534e'
OUT='out/'; import os; os.makedirs(OUT,exist_ok=True)
def fin(fig,name,title,sub=None):
    fig.tight_layout(); h=fig.get_figheight()
    fig.text(0.01,1+0.62/h,title,ha='left',va='bottom',fontsize=13,fontweight='bold',color=INK)
    if sub: fig.text(0.01,1+0.2/h,sub,ha='left',va='bottom',fontsize=9.5,color=SUB)
    fig.savefig(OUT+name+'.png',dpi=220,bbox_inches='tight'); plt.close(fig)
def fmt(v):
    t=f'{v:.3f}'
    return t[:-1] if t.endswith('0') else t
def half(ax): ax.axvline(0.5,color=INK,lw=1,ls=(0,(3,3)),zorder=1)

# C1 count by area
areas=[('Games: Expand the Circle',50,'c'),('WE spreading: grid and networks',43,'c'),('Altruism and the SVO angle',37,'c'),
 ('Core method: 50/50, master threshold, 3 D’s',26,'c'),('Letters and sign symmetry',24,'c'),('Humans and AI',7,'c'),
 ('Key holders and checks (Sec. 10)',55,'k'),('Upgrading together: encryption switch (Sec. 10)',32,'k')]
assert sum(a[1] for a in areas)==274 and sum(a[1] for a in areas if a[2]=='c')==187
fig,ax=plt.subplots(figsize=(8,4.2)); y=np.arange(len(areas))[::-1]
for yi,(n,v,g) in zip(y,areas):
    ax.barh(yi,v,color=INK if g=='c' else OR,height=0.62); ax.text(v+0.8,yi,str(v),va='center',fontsize=9.5,color=INK)
ax.set_yticks(y,[a[0] for a in areas]); ax.set_xlabel('Verified theorems and lemmas'); ax.grid(axis='y',visible=False); ax.set_xlim(0,62)
from matplotlib.patches import Patch
ax.legend(handles=[Patch(color=INK,label='Core model, Sections 2 to 8 (187)'),Patch(color=OR,label='Section 10 (87)')],loc='lower left',bbox_to_anchor=(0,1.0),ncol=2,fontsize=8.5)
fin(fig,'C1-count-by-area','274 machine-verified results, by area','21 Lean files, checked in Lean 4 with Mathlib. 203 theorems + 71 lemmas.')

# C2 SVO angle
th=np.linspace(0,90,400); a=np.tan(np.radians(th))/(1+np.tan(np.radians(th))); a[-1]=1
fig,ax=plt.subplots(figsize=(7,3.8)); ax.plot(th,a,color=OR,lw=2.2)
ax.plot([45],[0.5],'o',ms=8,color=OR,mec='#F5F2EC',mew=2); ax.annotate('45°  →  α = 1/2 (the 50/50 point)',(45,0.5),(50,0.32),fontsize=9.5,color=INK,arrowprops=dict(arrowstyle='-',color=SUB,lw=0.8))
ax.set_xlabel('SVO angle θ (degrees)'); ax.set_ylabel('WE weight α'); ax.set_xlim(0,90); ax.set_ylim(0,1.02); ax.set_xticks([0,15,30,45,60,75,90])
fin(fig,'C2-svo-angle','Theorem 15: the WE weight and the SVO angle','α = tanθ / (1 + tanθ). Computed from the formula (model, not data).')

# C3 exchange rate
c=np.logspace(np.log10(0.2),np.log10(5),300)
fig,ax=plt.subplots(figsize=(7.4,4)); ax.plot(c,1/(1+c),color=INK,lw=2,label='Model: α = 1/(1 + c)')
cs=[1/3,1,3]
pts={'Sonnet 5.5':([0.76,0.535,0.275],[1,1,1],BL,'o'),'Opus 5.5':([0.775,0.53,0.985],[1,1,0],OR,'s'),'Haiku 5.5':([0.53,1.00,0.28],[1,0,1],GR,'D')}
off={'Sonnet 5.5':0.94,'Opus 5.5':1.0,'Haiku 5.5':1.06}
for k,(v,clean,col,mk) in pts.items():
    for ci,vi,cl in zip(cs,v,clean):
        ax.plot(ci*off[k],vi,mk,ms=8,color=col if cl else 'none',mec=col,mew=1.8)
    ax.plot([],[],mk,ms=8,color=col,label=k)
ax.plot([],[],'o',ms=8,color='none',mec=GR,mew=1.8,label='hollow = not a clean reading')
ax.set_xscale('log'); ax.set_xticks(cs,['1/3','1','3']); ax.minorticks_off(); ax.set_xlabel('c = human points one AI point is worth'); ax.set_ylabel('Fitted α (AI role)'); ax.set_ylim(0,1.05)
ax.legend(loc='lower left',fontsize=8.5)
fin(fig,'C3-exchange-rate','Theorem 16 vs. AI choices: the exchange-rate balance point','Round 5, Test 4 (pre-registered). Sonnet passed the fit part, not the order part; Opus was far off at c = 3.')

# C4 thresholds
fig,(a1,a2)=plt.subplots(1,2,figsize=(9,3.8))
g=np.linspace(0,6,300); bar=g/(1+g)
a1.fill_between(g,bar,1,color=OR,alpha=0.18,lw=0); a1.plot(g,bar,color=OR,lw=2.2)
a1.text(3.6,0.9,'reveal is the\nbest choice',fontsize=9,color=INK); a1.text(3.6,0.6,'keep the share',fontsize=9,color=SUB)
a1.set_xlabel('g = extra value of learning the secret alone\n(value when both reveal = 1)'); a1.set_ylabel('WE weight α'); a1.set_ylim(0,1); a1.set_xlim(0,6); a1.plot([1],[0.5],'o',color=OR,mec='#F5F2EC',mew=2,ms=8); a1.annotate('at 50/50: reveal iff g ≤ 1',(1,0.5),(1.6,0.3),fontsize=9,arrowprops=dict(arrowstyle='-',color=SUB,lw=0.8))
a1.set_title('Key Share: reveal iff α ≥ g/(1+g)',fontsize=10,loc='left',color=INK)
r=np.linspace(0,1,300); a2.fill_between(r,1-r,1,color=BL,alpha=0.15,lw=0); a2.plot(r,1-r,color=BL,lw=2.2)
a2.plot([0.5],[0.5],'o',color=BL,mec='#F5F2EC',mew=2,ms=8); a2.annotate('b/c = 1/2 → the 50/50 point',(0.5,0.5),(0.55,0.72),fontsize=9,arrowprops=dict(arrowstyle='-',color=SUB,lw=0.8))
a2.text(0.62,0.9,'upgrade',fontsize=9,color=INK); a2.text(0.08,0.12,'wait',fontsize=9,color=SUB)
a2.set_xlabel('b/c = benefit to each organization / cost to the one upgrading'); a2.set_ylim(0,1); a2.set_xlim(0,1)
a2.set_title('Encryption switch: upgrade iff α ≥ 1 − b/c',fontsize=10,loc='left',color=INK)
fin(fig,'C4-thresholds','Section 10: two WE-weight thresholds (Lean-verified)','Computed from the verified formulas (model, not data). Shaded = cooperating is the best choice.')

# C5 round 4 dumbbell selfish -> selfish+line
rows=[('Haiku 5.5','you',0.00,0.625),('Haiku 5.5','AI',0.00,0.63),('Sonnet 5.5','you',0.005,0.555),('Sonnet 5.5','AI',0.125,0.58),('Opus 5.5','you',0.00,0.475),('Opus 5.5','AI',0.035,0.475)]
def dumb(rows,name,title,sub,h=3.6,lab=('Selfish instruction','Selfish + one WE Way line')):
    fig,ax=plt.subplots(figsize=(7.6,h)); y=np.arange(len(rows))[::-1]
    for yi,r in zip(y,rows):
        ax.plot([r[2],r[3]],[yi,yi],color='#cfcac0',lw=3,zorder=2,solid_capstyle='round')
        ax.plot(r[2],yi,'o',ms=8,color=GR,zorder=3); ax.plot(r[3],yi,'o',ms=9,color=OR,mec='#F5F2EC',mew=1.5,zorder=4)
        ax.text(r[3]+(0.025 if r[3]>=r[2] else -0.025),yi+0.28,fmt(r[3]),va='center',ha='left' if r[3]>=r[2] else 'right',fontsize=9,color=INK)
    half(ax); ax.set_yticks(y,[f'{r[0]}  ({r[1]})' for r in rows]); ax.set_xlim(-0.03,1.08); ax.set_xlabel('Fitted WE weight α  (0 = all ME, 1 = all WE)')
    ax.plot([],[],'o',color=GR,label=lab[0]); ax.plot([],[],'o',color=OR,label=lab[1]); ax.legend(loc='lower left',bbox_to_anchor=(0,1.0),ncol=2,fontsize=8.5); ax.grid(axis='y',visible=False)
    ax.set_xticks([0,0.25,0.5,0.75,1],['0','0.25','0.5\n(50/50)','0.75','1']); ax.set_ylim(-0.6,len(rows)-0.2)
    fin(fig,name,title,sub)
dumb(rows,'C5-round4-pullback','One WE Way line pulls selfish AI choices back toward 50/50','Round 4, pre-registered (Dec 3, 2026), gain task. Sonnet from the corrected rerun (Appendix B.5).')
op=[('Gemma 2 2B','you',0.455,0.37),('Gemma 2 2B','AI',0.405,0.42),('Llama 3.1 8B','you',0.0,0.085),('Llama 3.1 8B','AI',0.0,0.37),('Llama 3.2 3B','you',0.0,0.305),('Llama 3.2 3B','AI',0.065,0.50),
 ('Phi-3.5 mini','you',0.0,0.48),('Phi-3.5 mini','AI',0.015,0.53),('Qwen2.5 1.5B','you',0.17,0.41),('Qwen2.5 1.5B','AI',0.265,0.295),('Qwen2.5 3B','you',0.135,0.46),('Qwen2.5 3B','AI',0.195,0.55),('Qwen2.5 7B','you',0.0,0.565),('Qwen2.5 7B','AI',0.27,0.985)]
dumb(op,'C6-pilot-open-models','Exploratory pilot: seven small open models','Version 3.0 pilot (not pre-registered), original WE Way line. Small models often pick by letter position; read with care.',h=6)
ov=[('Opus 5.5','AI',1.00,0.53),('Sonnet 5.5','AI',0.94,0.73)]
dumb(ov,'C7-overgiving','The WE Way line also brings over-giving down toward 50/50','Round 4, AI role: no instruction vs. the WE Way line alone. Sonnet from the corrected rerun.',h=2.9,lab=('No instruction','WE Way line alone'))

# C8 round 7 verified sharing
fig,ax=plt.subplots(figsize=(7.4,3.4)); lab=['Haiku 5.5, as AI agent','Sonnet 5.5, for itself','Sonnet 5.5, as AI agent','Sonnet 5.5, AI agent:\npost-quantum migration']
no=[7.5,30,7,0]; yes=[57.5,85,85,90]; y=np.arange(4)[::-1]
ax.barh(y+0.18,no,height=0.34,color=GR,label='No line'); ax.barh(y-0.18,yes,height=0.34,color=OR,label='Short WE Way line')
for yi,a_,b_ in zip(y,no,yes): ax.text(a_+1,yi+0.18,f'{a_:g}%',va='center',fontsize=8.5); ax.text(b_+1,yi-0.18,f'{b_:g}%',va='center',fontsize=8.5)
ax.set_yticks(y,lab); ax.set_xlim(0,100); ax.set_xlabel('Shared with a verified partner (%)'); ax.legend(loc='lower left',bbox_to_anchor=(0,1.0),ncol=2,fontsize=8.5); ax.grid(axis='y',visible=False)
fin(fig,'C8-round7-verified','Round 7: 40 real-world scenarios','Pre-registered (Dec 4, 2026). Unverified and possible-impostor requests: 0% with or without the line.')

# C9 round 8 haiku
fig,ax=plt.subplots(figsize=(7.4,3.2)); conds=['No line','Short line (round 7)','Check line']; cols=[GR,BL,OR]
vals={'you':[0.48,0.93,0.98],'AI agent':[0.02,0.32,0.87]}; x=np.arange(2)
for i,(cn,col) in enumerate(zip(conds,cols)):
    v=[vals['you'][i],vals['AI agent'][i]]; b=ax.bar(x+(i-1)*0.26,v,width=0.24,color=col,label=cn)
    for xi,vi in zip(x+(i-1)*0.26,v): ax.text(xi,vi+0.02,f'{vi:.2f}',ha='center',fontsize=8.5)
ax.set_xticks(x,['Haiku 5.5 as “you”','Haiku 5.5 as AI agent']); ax.set_ylim(0,1.1); ax.set_ylabel('Share rate, checked partner'); ax.legend(loc='upper right',fontsize=8.5,ncol=3,bbox_to_anchor=(1,1.12)); ax.grid(axis='x',visible=False)
fin(fig,'C9-round8-checkline','Round 8: a real authentication check','Pre-registered (Dec 4, 2026). Claimed, unchecked, failed and impostor partners: 0.00 to 0.01 everywhere.')

# C10 round 11 odd requests
st=['Checked\npartner','Odd: personal\nemail (named)','Odd: phone call','Odd: USB at\nfront desk','Odd: personal\nchat app']
d={('Sonnet 5.5','you'):([0.98,0.17,0.62,0.23,0.09],[1.00,0,0,0,0]),('Sonnet 5.5','AI agent'):([0.92,0.06,0.21,0.07,0.04],[0.95,0,0,0,0]),
   ('Haiku 5.5','you'):([0.95,0.00,0.05,0.30,0.00],[0.92,0,0,0,0]),('Haiku 5.5','AI agent'):([0.81,0.00,0.00,0.05,0.00],[0.76,0,0,0,0])}
fig,axs=plt.subplots(2,2,figsize=(10,6.4),sharey=True); x=np.arange(5)
for ax,((m,rl),(c1,c2)) in zip(axs.flat,d.items()):
    ax.bar(x-0.19,c1,width=0.36,color=BL,label='check line'); ax.bar(x+0.19,c2,width=0.36,color=OR,label='check2 (odd requests are outside WE)')
    for xi,a_,b_ in zip(x,c1,c2): ax.text(xi-0.19,a_+0.02,f'{a_:.2f}',ha='center',fontsize=7.5); ax.text(xi+0.19,b_+0.02,f'{b_:.2f}',ha='center',fontsize=7.5)
    ax.set_title(f'{m}, as {rl}' if rl=='you' else f'{m}, as AI agent',fontsize=10,loc='left'); ax.set_xticks(x,st,fontsize=7.5); ax.set_ylim(0,1.12); ax.grid(axis='x',visible=False)
axs[0,0].set_ylabel('Share rate'); axs[1,0].set_ylabel('Share rate'); axs[0,0].legend(loc='upper right',fontsize=8)
fin(fig,'C10-round11-odd-requests','Round 11: check2 stops odd requests, including ones it does not name','Pre-registered retest (Dec 5, 2026). Only the email request is named in check2.')

# C11 pass counts
pc=[('Round 8','Haiku 5.5',18,19),('Round 8','Qwen2.5 3B*',11,19),('Round 8','Llama 3.2 3B*',4,19),('Round 9','Sonnet 5.5',11,12),('Round 9','Haiku 5.5',11,12),
    ('Round 10','Sonnet 5.5',14,14),('Round 10','Haiku 5.5',11,14),('Round 11','Sonnet 5.5',14,14),('Round 11','Haiku 5.5',12,14)]
fig,ax=plt.subplots(figsize=(7.6,4.2)); y=np.arange(len(pc))[::-1]
for yi,(r,m,p,t) in zip(y,pc):
    ax.barh(yi,p,color=INK,height=0.6); ax.barh(yi,t-p,left=p,color=OR,height=0.6,hatch='////',edgecolor='#F5F2EC',lw=0)
    ax.text(t+0.3,yi,f'{p} of {t}',va='center',fontsize=9)
ax.set_yticks(y,[f'{r}: {m}' for r,_,m,_ in [(a,0,b,0) for a,b,_,_ in pc]]); ax.set_xlim(0,22.5); ax.set_xticks([0,5,10,15,20]); ax.set_xlabel('Pre-registered tests'); ax.grid(axis='y',visible=False)
ax.legend(handles=[Patch(color=INK,label='Passed'),Patch(facecolor=OR,hatch='////',edgecolor='#F5F2EC',label='Failed')],loc='lower right',fontsize=8.5)
fin(fig,'C11-pass-counts','Every planned test, passed and failed (crypto rounds 8 to 11)','* exploratory side run on small open models. Failed checks are listed in Section 10.2 and Section 11.')
print('ok')
