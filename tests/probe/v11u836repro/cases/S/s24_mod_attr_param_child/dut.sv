(* top_attr = "t" *)
module top(input logic a, output logic y);
  sub u(.a(a), .y(y));
endmodule
(* sub_attr = 7 *)
module sub(input logic a, output logic y);
  assign y = a;
endmodule
