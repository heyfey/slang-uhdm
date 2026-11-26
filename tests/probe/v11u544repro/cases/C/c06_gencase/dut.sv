module dut #(parameter int M = 1) (input logic [7:0] a, output logic [7:0] o);
  case (M)
    0: begin : g0
      assign o = a;
    end
    1: begin : g1
      function automatic logic [7:0] f(logic [7:0] x);
        return ~x;
      endfunction
      assign o = f(a);
    end
    default: begin : gd
      assign o = 0;
    end
  endcase
endmodule
