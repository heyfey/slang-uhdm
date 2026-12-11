module dut(input logic a, b, output logic z);
  int arr [3];
  initial begin
    lbl: foreach (arr[i]) arr[i] = i;
  end
endmodule
