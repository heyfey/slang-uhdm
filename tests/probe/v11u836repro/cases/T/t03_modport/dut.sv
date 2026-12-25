interface bus;
  logic d;
  (* k = "v" *) modport mp(input d);
endinterface
module top;
  bus b();
endmodule
