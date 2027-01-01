module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  case (P)
    2: begin : g
      sz u1 (.d(v[P:0]), .q(o));
    end
    default: ;
  endcase
endmodule
