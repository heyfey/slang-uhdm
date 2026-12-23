// pass 571 EP control: the enum is used directly, no struct.
package p;
typedef enum logic [2-1:0] {A0 = 2'b00, A1 = 2'b01} e_t;
endpackage
module dut(input p::e_t i, output logic [1:0] o);
  assign o = i;
endmodule
