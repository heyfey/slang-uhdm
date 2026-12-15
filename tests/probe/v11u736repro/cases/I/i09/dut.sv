package q2;
  parameter bit [3:0] PA = 4'h5;
  typedef struct packed { logic [3:0] a; logic [7:0] v; } e_t;
  parameter e_t C = '{a: 4'h1, v: {PA, 4'h3}};
endpackage
module sub import q2::*; #(parameter int W=8) (output logic [W-1:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    if (k == 0) begin : h
      assign o = C.v;
    end
  end
endmodule
module top(output logic [7:0] o); sub #(.W(8)) u(.o(o)); endmodule
