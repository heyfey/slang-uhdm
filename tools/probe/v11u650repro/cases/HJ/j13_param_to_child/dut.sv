package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package tracer;
  import colors::*;
endpackage
module leaf #(parameter logic [2:0] RV = '0) (output logic [2:0] o);
  assign o = RV;
endmodule
module dut (output logic [2:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN};
  leaf #(.RV({PX})) u (.o(o));
endmodule
