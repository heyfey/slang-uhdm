// r11u530 grid GI: the nested shape under an override from the package
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd0};
endpackage
module dut import p::*; #(parameter cfg_t pt = '0) (input logic a, output logic o);
  if (pt.X) begin
    assign o = a;
  end else begin
    if (pt.Y) begin : yes
      assign o = ~a;
    end else begin : no
      assign o = 1'b0;
    end
  end
endmodule
module top(input logic a, output logic o);
  dut #(.pt(p::CFG)) u(.a(a), .o(o));
endmodule
