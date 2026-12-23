module child #(parameter int N = 4) (output logic [N-1:0] o);
  parameter logic [N-1:0] P = 10/0;
  assign o = P;
endmodule
module top(output logic [11:0] o);
  for (genvar g = 1; g < 4; g++) begin : G
    child #(.N(4*g)) u(.o());
  end
  assign o = '0;
endmodule
