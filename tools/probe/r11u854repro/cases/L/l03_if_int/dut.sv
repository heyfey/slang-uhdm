module top(input int x, output logic z);
  always_comb
    if (x matches 5) z = 0;
    else z = 1;
endmodule
