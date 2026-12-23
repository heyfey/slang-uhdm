module top #(parameter type T = logic [3:0]) (output logic [7:0] q);
  localparam T [1:0] LP = 8'hA5;
  assign q = LP;
endmodule
