module sel #(parameter int WIDTH = 8, parameter type DATA_TYPE = logic [WIDTH-1:0], parameter DATA_TYPE DEFAULT = DATA_TYPE'(0)) (output logic o);
  assign o = 1'b0;
endmodule
module dut (output logic o);
  sel u (.o);
endmodule
