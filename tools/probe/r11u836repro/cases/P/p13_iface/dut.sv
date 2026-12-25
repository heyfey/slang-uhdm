interface ifc(a);
  (* k = "v" *)
  input a;
  wire a;
endinterface
module top(input x);
  ifc u(.a(x));
endmodule
