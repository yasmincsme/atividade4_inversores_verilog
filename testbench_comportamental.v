//iverilog testbench_comportamental.v inversor_comportamental.v -o build/c.out
//vvp build/c.out

`timescale 1ns / 1ps 

module tb_inv;
    reg a;
    wire y1, y2;

    inversor_comportamental gate_inst0(.b(y1), .a(a));
    inversor_comportamental gate_inst1(.b(y2), .a(y1));

    initial begin
        $dumpfile("wave/onda0.vcd");
        $dumpvars(0, tb_inv);
        $monitor ("Tempo=%0t | a=%b | y1=%b (saída 1) | y2=%b (saída 2)", $time, a, y1, y2);
        a = 1'b0;

        #5 a = 1'b1;

        #5 a = 1'b0;

        #5 a = 1'b1;

        #5 a = 1'b0;

        $finish;
    end

endmodule