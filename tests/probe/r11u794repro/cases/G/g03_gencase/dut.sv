module sub(input a, output b);
endmodule
module top;
  localparam int P = 1;
  case (P)
    1: begin : g
      sub u(.a(gn), .b(gm));
    end
    default: begin : h
    end
  endcase
endmodule
