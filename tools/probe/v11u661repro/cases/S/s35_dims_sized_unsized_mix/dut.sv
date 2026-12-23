module top(input logic [11:0] k, output logic [11:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t [2'd2:'0] c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endmodule
