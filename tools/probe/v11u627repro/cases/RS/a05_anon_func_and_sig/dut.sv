module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  function automatic logic [2:0] g(input PT [1:0] a);
    return a[0].pay;
  endfunction
  PT [1:0] arr;
  assign arr = '0;
  assign y = g(arr);
endmodule
