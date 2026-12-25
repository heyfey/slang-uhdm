interface bus;
  logic d;
endinterface
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    (* k = "v" *) bus b();
  end
endmodule
