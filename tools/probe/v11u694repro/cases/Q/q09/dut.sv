package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  parameter in_t PA [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
endpackage
module leaf #(parameter pk::in_t C [2] = '{'{a: 4'h0, b: 4'h7}, '{a: 4'hf, b: 4'he}}) (input logic i, output logic [7:0] o);
  assign o = C[i];
endmodule
module dut (input logic i, output logic [7:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam pk::in_t GL [2] = '{'{a: 4'h5, b: 4'h6}, '{a: 4'h8, b: 4'h9}};
    leaf #(.C(GL)) u (i, o[k]);
  end
endmodule
