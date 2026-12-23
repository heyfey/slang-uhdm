module dut(input logic [1:0] s, input logic a, b, output logic y);
  always_comb (* full_case = 1,
                 parallel_case *)
    begin
      case (s)
        2'd0: y = a;
        default: y = b;
      endcase
    end
endmodule
