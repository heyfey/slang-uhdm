typedef struct packed { logic [3:0] k; } alt_s;
module leaf #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic y);
  PT [1:0] arr;
  assign arr = '0;
  assign y = arr[1][0];
endmodule
module dut (output logic y1, output logic y2);
  leaf #(.PT(alt_s)) a (.y(y1));
  leaf b (.y(y2));
endmodule
