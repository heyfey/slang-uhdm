module dut #(parameter P = 1) (output logic [3:0] y);
  typedef logic [1:0] be_t;
  case (P)
    1: begin : g
      be_t [1:0] be;
      assign be = '1;
      assign y = be;
    end
    default: begin : h
      assign y = '0;
    end
  endcase
endmodule
