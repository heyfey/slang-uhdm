interface intf; logic sig; modport mp(input sig); endinterface
module m(intf.mp i, input a, input en, output z);
  rnmos s(mp, a, en);
  initial $display(i.sig);
  assign z = a;
endmodule
module top; intf ii(); logic a, en; wire z; m u(ii, a, en, z); endmodule
