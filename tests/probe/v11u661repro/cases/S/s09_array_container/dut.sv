module top(input logic [3:0] k, output logic [3:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    box_t b [2];
    assign b[0] = k;
    assign b[1] = k;
    assign z = b[1];
  end
endmodule
