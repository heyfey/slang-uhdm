// v11u530 attack GI: two instances, one overriding the struct, nested condition
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module sub import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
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
module dut(input logic a, output logic o1, output logic o2);
  sub u1(.a(a), .o(o1));
  sub #(.pt('{X: 5'd0, Y: 5'd0, Z: 5'd3})) u2(.a(a), .o(o2));
endmodule
