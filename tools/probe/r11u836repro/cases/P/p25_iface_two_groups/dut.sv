interface ifc(a);
  (* k1 = "v" *) (* k2 = "w" *)
  input a;
endinterface
module top(input x);
  ifc u(.a(x));
endmodule
