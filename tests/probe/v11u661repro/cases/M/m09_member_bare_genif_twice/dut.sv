module leaf(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b;
    assign b = k;
    assign z = b.c.f;
  end
endmodule
module top #(parameter bit EN = 1) (input logic [3:0] k, output logic [7:0] z);
  if (EN) begin : on
    leaf u0(.k(k), .z(z[3:0]));
    leaf u1(.k(k), .z(z[7:4]));
  end
endmodule
