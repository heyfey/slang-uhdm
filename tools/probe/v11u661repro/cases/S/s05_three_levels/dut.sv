module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    typedef struct packed {box_t x;} crate_t;
    crate_t r;
    assign r = k;
    assign z = r;
  end
endmodule
