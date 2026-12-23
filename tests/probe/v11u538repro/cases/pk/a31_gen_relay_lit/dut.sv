module sub #(parameter logic [3:0] P [2] = '{4'h0, 4'h0}) (output logic [3:0] y);
  assign y = P[0] ^ P[1];
endmodule
module dut #(parameter logic [3:0] Q [2] = '{4'h3, 4'h5}) (output logic [3:0] y);
  if (1) begin : g
    sub #(.P(Q)) u (.y(y));
  end
endmodule
