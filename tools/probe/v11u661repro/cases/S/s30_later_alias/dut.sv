module top(input logic [3:0] k, output logic [7:0] z);
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t c;} box_t;
    typedef cell_t al_t;
    box_t b;
    al_t a;
    assign b = k;
    assign a = k;
    assign z = {b, a};
  end
endmodule
