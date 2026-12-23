// ports typed $unit:: packed struct and union
typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pr_t;
typedef union packed { logic [7:0] b; pr_t p; } un_t;
module dut(input $unit::pr_t a, output $unit::un_t z);
  assign z.p = a;
endmodule
