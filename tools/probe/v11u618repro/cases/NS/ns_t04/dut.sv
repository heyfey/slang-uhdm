module child (output logic [3:0] o);
  parameter bit [3:0] P = '0;
  assign o = P;
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  for (genvar g = 0; g < 2; g++) begin : G
    child #(.P(X + g)) u(.o());
  end
  assign o = '0;
endmodule
