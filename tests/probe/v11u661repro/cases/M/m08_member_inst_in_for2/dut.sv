module leaf(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [1:0] lo; logic [1:0] hi;} pair_t;
    typedef struct packed {pair_t [1:0] el;} row_t;
    row_t r;
    assign r = {k, k};
    assign z = r.el[0];
  end
endmodule
module top(input logic [3:0] k, output logic [7:0] z);
  for (genvar j = 0; j < 2; j++) begin : lp
    leaf u(.k(k), .z(z[4*j+:4]));
  end
endmodule
