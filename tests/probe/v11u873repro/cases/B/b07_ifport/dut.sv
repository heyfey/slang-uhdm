interface intf; logic sig; endinterface
module m(intf i, input a, input en, output z);
  rnmos s(sig, a, en);
  initial $display(i.sig);
  assign z = a;
endmodule
module top; intf ii(); logic a, en; wire z; m u(ii, a, en, z); endmodule
