interface ifc(input logic [3:0] k);
  logic [3:0] z;
  if (1) begin : blk
    typedef struct packed {logic [3:0] f;} cell_t;
    typedef struct packed {cell_t [0:0] c;} box_t;
    box_t b;
    assign b = k;
    assign z = b;
  end
endinterface
module top(input logic [3:0] k, output logic [3:0] z);
  ifc i(.k(k));
  assign z = i.z;
endmodule
