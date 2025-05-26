# Energy uptake, assimilation and mobilization

For an individual in school $i$, the energy uptake  from food at time step $t$
is described by a Holling’s type 1 functional response $f$ ([Hol59](#Hol59)) that depends on its
somatic mass $w(i, t)$ ([CW04](#CW04), [HJorgensen14](#HJorgensen14), [SC04](#SC04), ) in two ways.

First, it determines prey food biomass $P(i,t)$ available to an individual of school $i$  from the other schools and lower trophic levels present in the same grid cell $c(i,t)$  according to a minimum $R_{min}(s(i))$ and a maximum $R_{max}(s(i))$ predator to prey size ratio ([SC04](#SC04), [TSJ+09](#TSJ+09), ):

$$
P(i,t) = \dfrac{\sum_j{   \gamma(s(i), s(j)) B(j, t)}}{N(i, t)}
$$

with

$$
j \in \left( j \lor (c(j,t)=c(i,t)) \left( \dfrac{L(i,t)}{R_{max}(i)} \leq L(j, t) \leq \dfrac{L(i,t)}{R_{min}(i)} \right) \right)
$$

where $\gamma(s(i), s(j))$ is the accessibility coefficient essentially determined by
the position of potential prey schools $j$  in the water column relative to that of school $i$
and $B(j,t) = N(j,t) w(j, t)$  is the biomass of prey school $j$ . Second, it sets the
maximum possible ingestion rate according to an allometric function with a scaling exponent $\beta$. The energy uptake can then be written as:

$$
I(i,t) = f(P(i,t)) = min(P(i,t); I_{max}(i) \psi(i, t) w(i,t) ^{\beta}
$$

with $I_{max}(i)$  the maximum ingestion rate per mass unit at exponent $\beta$ (or mass-specific maximum ingestion rate) of individuals in school $i$  and $\psi(i,t)$
a multiplicative factor that depends of their life stage according to:

$$
\psi(i, t) =
\Biggl \\{
{
 \theta \text{ if } a(i,t) < a_l
 \atop
 1\text{ otherwise }
}
$$

where $a_l$  is age at the end of a fast growth period (e.g larval period or the larval and post-larval period) and $\theta$  a factor accounting
for higher mass-specific maximum ingestion rate at this stage. A portion $\xi$  of the energy uptake $I(i,t)$ is assimilated,
a fraction $1 - \xi$ being lost due to excretion and faeces egestion.


![](_static/schema_resume_bioen.png)
:align: center

No reserves are modeled in EV-OSMOSE, hence all the assimilated energy
can be directly mobilized. Mobilized energy $E_M$ , referred to as active metabolic rate in
the ecophysiology literature, fuels all metabolic processes such as maintenance, digestion,
foraging, somatic growth, gonadic growth, etc… The mobilization of energy relies on the
use of oxygen to transform the energy held in the chemical bonds of nutrients into a usable
form, namely ATP [Cla19](#Cla19). In consequence, the maximum possible energy mobilized at a given
temperature depends directly on dissolved oxygen saturation and, as temperature increases, on the
capacity of individuals to sustain oxygen uptake and delivery for ATP
production (see section 1.2.1 Basic principles for more details). The mobilized energy rate $E_M$  is thus described by

$$
E_M(i,t) = \xi I(i,t) \lambda \left([O_2](i, t)\right) \varphi_M(T(i, t))
$$

with $\lambda \left([O_2](i, t)\right)$ and $\phi_M(T(i, t))$  being the mobilization responses to dissolved oxygen saturation
and temperature encountered by school $i$  in the grid cell it occupies at time $t$ .
These are scaled between 0 and 1 such that, in optimal conditions, all assimilated energy $E_M(i,t) = \xi I(i, t)$
can be mobilized and, in suboptimal conditions, only a fraction of assimilated energy
can be mobilized ($E_M(i,t) < \xi I(i, t)$). More precisely, the effect of dissolved oxygen is described by a dose-response
function $\lambda$ [TFSMC+19](#TFSMC+19) which increases with the saturation of dissolved oxygen:

$$
\lambda([O_2]) = C_{O,1} \dfrac{[O_2]}{[O_2] + C_{O, 2}}
$$

with $C_{O,1}$ and $C_{O, 2}$ the asymptote and the slope of the dose-response function.

The effect of temperature  is described according to the [JL46](#JL46) model (cf. [PDS15](#PDS15)):

$$
\varphi_{M}(T) = \Phi \dfrac
{e^{\dfrac{-\varepsilon{}_M}{k_BT}}}
{1 +
 \dfrac{\varepsilon_M}{\varepsilon{}_D - \varepsilon{}_M}
 e^{\dfrac{\varepsilon{}_D}{k_B}\left(\dfrac{1}{T_P} - \dfrac{1}{T}\right)}
}
$$

with $k_B$  the Boltzmann constant, $\varepsilon_M$ the activation energy for the Arrhenius-like increase
in mobilized energy with temperature $T$ before reaching its peak value at $T_P$ , $\varepsilon_D$  the activation energy for the energy mobilization decline with $T$  after $T_P$ , and

$$
\Phi = \left(1 +  \dfrac{\varepsilon_M}{\varepsilon{}_D - \varepsilon{}_M}\right) {e^{\dfrac{\varepsilon{}_M}{k_BT}}}
$$

a standardizing constant insuring that $\psi_M(T_P) = 1$.

The thermal responses of the bioenergetic fluxes is summarized in figure below


![]( img/OCLTT_fig_FF.png)

Thermal responses of the bioenergetic fluxes from ingestion to tissue growth in Bioen-OSMOSE. The net energy rate dome-shaped curve (in red) conforms to the OCLTT theory and the
principle of TPC. Food shortage impacts ingested energy and downstream fluxes. Hypoxia impacts
mobilized energy and downstream fluxes. The maximum of the net energy rate (red curve) is called $T_{opt}$
hereafter.


---
<a name="Hol59">Hol59</a>
Crawford S Holling. The components of predation as revealed by a study of small-mammal predation of
the european pine sawfly1. The Canadian Entomologist, 91(5):293–320, 1959.

<a name="CW04">CW04</a>Villy Christensen and Carl J Walters. Ecopath with ecosim: methods, capabilities and limitations. Ecolog-
ical modelling, 172(2-4):109–139, 2004.

<a name="HJorgensen14">HJorgensen14</a>
Rebecca E Holt and Christian Jørgensen. Climate warming causes life-history evolution in a model
for atlantic cod (gadus morhua). Conservation Physiology, 2(1):cou050, 2014.

<a name="SC04">SC04</a> YJ Shin and P Cury. Using an individual-based model of fish assemblages to study the response of
size spectra to changes in fishing. CANADIAN JOURNAL OF FISHERIES AND AQUATIC SCIENCES,
61(3):414–431, MAR 2004. doi:10.1139/F03-154.

<a name="TSJ+09">TSJ+09</a>
M. Travers, Y.-J. Shin, S. Jennings, E. Machu, J.A. Huggett, J.G. Field, and P.M. Cury. Two-way cou-
pling versus one-way forcing of plankton and fish models to predict ecosystem changes in the benguela.
Ecological Modelling, 220("21):3089 – 3099, 2009. Selected Papers from the Sixth European Confer-
ence on Ecological Modelling - ECEM '07, on Challenges for ecological modelling in a changing world:
Global Changes, Sustainability and Ecosystem Based Management, November 27-30, 2007, Trieste, Italy.
doi:10.1016/j.ecolmodel.2009.08.016.

<a name="TFSMC+19">TFSMC+19</a>
Yoann Thomas, Jonathan Flye-Sainte-Marie, Denis Chabot, Arturo Aguirre-Velarde, Gonçalo M. Mar-
ques, and Laure Pecquerie. Effects of hypoxia on metabolic functions in marine organisms: observed
patterns and modelling assumptions within the context of dynamic energy budget (deb) theory. Jour-
nal of Sea Research, 143:231–242, 2019. Ecosystem based management and the biosphere: a new
phase in DEB research. URL: https://www.sciencedirect.com/science/article/pii/S1385110118300315,
doi:https://doi.org/10.1016/j.seares.2018.05.001.

<a name="Cla19">Cla19</a>
Andrew Clarke. Energy flow in growth and production. Trends in ecology & evolution, 34(6):502–509,
2019.

<a name="JL46">JL46</a>
Frank H. Johnson and Isaac Lewin. The growth rate of e. coli in relation to tem-
perature,
quinine and coenzyme. Journal of Cellular and Comparative Physiol-
ogy,
28(1):47–75,
1946.
URL:
https://onlinelibrary.wiley.com/doi/abs/10.1002/jcp.
1030280104,
arXiv:https://onlinelibrary.wiley.com/doi/pdf/10.1002/jcp.1030280104,
doi:https://doi.org/10.1002/jcp.1030280104.

<a name="PDS15">PDS15</a>
Samraat Pawar, Anthony I Dell, and Van M Savage. From metabolic constraints on individuals to the
dynamics of ecosystems. In Aquatic functional biodiversity, pages 3–36. Elsevier, 2015.