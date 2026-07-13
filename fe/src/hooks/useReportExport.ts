import { api } from "@/lib/api";

export function useReportExport() {
  const downloadReport = async (reportType: string) => {
    const from = new Date();
    from.setDate(from.getDate() - 7);
    const to = new Date();

    const params = {
      from: from.toISOString().split("T")[0],
      to: to.toISOString().split("T")[0],
    };

    try {
      const response = await api.get(`/reports/export/pdf/${reportType}`, {
        params,
        responseType: "blob",
      });

      const url = window.URL.createObjectURL(new Blob([response.data]));
      const link = document.createElement("a");
      link.href = url;
      link.setAttribute("download", `${reportType}-report.pdf`);
      document.body.appendChild(link);
      link.click();
      link.remove();
      window.URL.revokeObjectURL(url);
    } catch {
      console.error("Failed to download report");
    }
  };

  return { downloadReport };
}
