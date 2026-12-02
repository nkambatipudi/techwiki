
Fp = 150;
Fst = 300;
Ap = 1;
Ast = 60;
Fs = 1e3;

dbutter = designfilt("lowpassiir", PassbandFrequency=Fp, StopbandFrequency=Fst, ...
    PassbandRipple=Ap, StopbandAttenuation=Ast, SampleRate=Fs, DesignMethod="butter");

dcheby1 = designfilt("lowpassiir", PassbandFrequency=Fp, StopbandFrequency=Fst, ...
    PassbandRipple=Ap, StopbandAttenuation=Ast, SampleRate=Fs, DesignMethod="cheby1");

dcheby2 = designfilt("lowpassiir", PassbandFrequency=Fp, StopbandFrequency=Fst, ...
    PassbandRipple=Ap, StopbandAttenuation=Ast, DesignMethod="cheby2", SampleRate=Fs);

dellip = designfilt("lowpassiir", PassbandFrequency=Fp, StopbandFrequency=Fst, ...
    PassbandRipple=Ap, StopbandAttenuation=Ast, DesignMethod="ellip", SampleRate=Fs);

FilterOrders = [filtord(dbutter) filtord(dcheby1) ...
    filtord(dcheby2) filtord(dellip)];

disp(FilterOrders)

fa = filterAnalyzer(dbutter,dcheby1,dcheby2,dellip, ...
    FilterNames=["Butterworth","Chebyshev_Type_I" ...
    "Chebyshev_Type_II" "Elliptic"]);
zoom(fa,"xy",[0 1e3 -80 2])

