module top #(parameter int unsigned P = 0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  case (P)
    0: begin : g_b
      logic u;
      assign u = w & (|P);
      assign o = u;
    end
    default: begin : g_c
      assign o = 1'b0;
    end
  endcase
endmodule
