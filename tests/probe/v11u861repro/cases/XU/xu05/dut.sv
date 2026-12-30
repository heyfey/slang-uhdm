module top;
  logic [7:0] a, x;
  initial case (a)
    $my_f(1): x = 1;
    default: x = 0;
  endcase
endmodule
