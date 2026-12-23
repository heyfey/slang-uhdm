// An interface instance's port connection with a trailing part select.
interface bus_if(input logic [7:0] d); endinterface
module dut(input logic [1:0] k, output logic [7:0] o);
  logic [15:0] arr [4];
  bus_if bi (.d(arr[k][7:0]));
  assign o = bi.d;
endmodule
