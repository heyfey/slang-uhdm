module top(output logic signed [7:0] o);
  parameter logic signed [7:0] P = 4'b1010;
  assign o = P;
endmodule
