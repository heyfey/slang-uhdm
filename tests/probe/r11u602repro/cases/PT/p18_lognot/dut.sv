module top(output logic o);
  localparam bit [1:!1] P = 2'b10;
  assign o = P[0];
endmodule
