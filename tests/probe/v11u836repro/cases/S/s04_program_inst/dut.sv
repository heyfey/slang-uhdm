program prg(input logic a);
endprogram
module top(input logic a);
  (* k = "v" *) prg p(.a(a));
endmodule
