// r11u530 grid GI: nested if reading the package localparam directly
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd0};
endpackage
module dut import p::*; (input logic a, output logic o);
  if (CFG.X) begin
    assign o = a;
  end else begin
    if (CFG.Y) begin : yes
      assign o = ~a;
    end else begin : no
      assign o = 1'b0;
    end
  end
endmodule
