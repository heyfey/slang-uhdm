typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [1:0] o);
  for (genvar g = 0; g < 2; g++) begin : gb
    T [3:0] x;
    assign x = '0;
    assign o[g] = x[0].op[0];
  end
endmodule
