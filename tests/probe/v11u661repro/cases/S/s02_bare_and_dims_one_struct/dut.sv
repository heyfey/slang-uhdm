module top(input logic [11:0] k, output logic [11:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c; cell_t [1:0] d;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
