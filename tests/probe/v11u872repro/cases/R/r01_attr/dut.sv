module a(input x);
endmodule
(* keep = 1 *)
module a(input y);
endmodule
module top;
  a i(.x(1'b0));
endmodule
